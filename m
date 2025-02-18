From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add option to automatically generate self-signed cert
Date: Tue, 18 Feb 2025 22:47:33 +0000
Message-ID: <381636.rc1960699472@nixpkgs.nixlore.dev>
In-Reply-To: <381636.rc1958701087@nixpkgs.nixlore.dev>
References: <381636@nixpkgs.nixlore.dev> <381636.rc1958701087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381636#discussion_r1960699472
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -879,6 +891,41 @@ in
> [...]
> +          if [[ ! -f ${esc tls_chain} ]]; then
> +            directories=("$(dirname ${esc tls_chain})" "$(dirname ${esc tls_key})")
> +            mkdir -p "''${directories[@]}"
> +            ${certtool} --generate-privkey --outfile=${esc tls_key} --key-type=rsa --sec-param=high
> +            ${certtool} --generate-self-signed --load-privkey=${esc tls_key} --outfile=${esc tls_chain} --template=${template_file}
> +            chmod 0500 "''${directories[@]}"
> +            chmod 0400 ${esc tls_key} ${esc tls_chain}
> +            chown kanidm:kanidm ${esc tls_key} ${esc tls_chain} "''${directories[@]}"

It should be able to write to its state directory (/var/lib/kanidm), and it looks like you chown the files to the kanidm user at the end. Do you have a specific need to customize the certificate path? Otherwise I believe this should just work by generating the certificate in preStart
