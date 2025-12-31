From: "oscarhermoso" <oscarhermoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Wed, 31 Dec 2025 02:26:51 +0000
Message-ID: <309623.c3701284250@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-3701284250
X-GitHub-Login: oscarhermoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thankyou @Aleksanaa, I finally got it working with these steps:

With NixOS already running, (in my case, `wsl -d NixOS`), log in as root:

```sh
sudo -s
```

Copy your additional CA certificate into `/etc/nixos`

```sh
cp company-ca.pem /etc/nixos/company-ca.pem     # just the CA certificate, no need to modify any certificate bundles
```

Modify `/etc/nixos/configuration.nix`:

```sh
nano /etc/nixos/configuration.nix
```

Use a **relative** path to specify the location of the additional CA certificate:

```nix
security.pki.certificateFiles = [ ./company-ca.pem ];
```

Rebuild once with [offline flags](https://discourse.nixos.org/t/how-to-install-nixos-with-a-self-signed-cert/55777/2):

```sh
nixos-rebuild switch --option substitute false
```

Everything should now be working 🥳, you should be able to rebuild again online without any TLS errors:

```sh
nixos-rebuild switch
```
