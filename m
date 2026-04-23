From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Thu, 23 Apr 2026 17:01:12 +0000
Message-ID: <370444.c4306275472@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4306275472
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CertainLach use of kdialog would seem to presume at least an existing graphical environment, would that not make it less portable to settings such as isolated installs from non-graphical installer?

impure secretGenerators are running on the localhost or on the any other host specified with `impureOn` attribute, without any sandboxing, e.g I have such secret generator for my homelab:
```nix
  mkKubernetesCert =
    {
      subj,
      sans ? [ ],
      # Host with deployed openssl HSM
      impureOn,
    }:
    {
      mkImpureSecretGenerator,
    }:
    mkImpureSecretGenerator {
      inherit impureOn;
      script = ''
        cacert=~/ca/kubernetes-intermediateCA.crt

        params=$(mktemp)
        csr=$(mktemp)
        cert=$(mktemp)
        openssl ecparam -genkey -name secp384r1 -out $params
        openssl req -new -key $params \
          -subj "${
            lib.strings.concatStringsSep "" (lib.attrsets.mapAttrsToList (k: v: "/${k}=${v}") subj)
          }" \
          ${
            lib.optionalString (
              sans != [ ]
            ) "-addext \"subjectAltName = ${lib.strings.concatStringsSep "," sans}\""
          } \
          -out $csr
        hsms x509 -req \
            -days 365 -in $csr \
            -CA $cacert \
            -CAkey "pkcs11:object=Homelab Kubernetes Intermediate CA;type=private" -CAkeyform=engine \
            -CAcreateserial \
            -copy_extensions copy -out $cert

        expires_at=$(sudo openssl x509 -in $cert -noout -enddate | cut -d= -f2 | xargs -I{} date -u -d {} +"%Y-%m-%dT%H:%M:%S.%NZ")

        mkdir $out
        echo -n $expires_at > $out/expires_at
        cat $params | gh private --output $out/secret
        cat $cert | gh public --output $out/public
      '';
      parts.secret.encrypted = true;
      parts.public.encrypted = false;
    };
```

`askPass` secret generator is only intended for basic remote deployments running from gui workstations, yes (at least for the initial deployment, as the subsequent deployments will just read the secret stored in the state file)

But you can write the secret generator in any way you want. When many hosts are being deployed, it is hard to have proper shell prompts interleaved with the deployment logs/progress bars/etc, this is why I used gui prompts for mkAskPass.
