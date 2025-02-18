From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add option to automatically generate self-signed cert
Date: Tue, 18 Feb 2025 22:36:20 +0000
Message-ID: <381636.rc1960688218@nixpkgs.nixlore.dev>
In-Reply-To: <381636.rc1958701087@nixpkgs.nixlore.dev>
References: <381636@nixpkgs.nixlore.dev> <381636.rc1958701087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381636#discussion_r1960688218
X-GitHub-Login: shelvacu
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

Also obviously the kanidm user doesn't have permission to create directories and change permissions, so this would have to be split into a `systemd.tmpfiles` entry to create the dir and then a separate service to generate the cert, and they have to be ordered correctly.
