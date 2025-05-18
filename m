From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Sun, 18 May 2025 07:59:51 +0000
Message-ID: <405600.rc2094423971@nixpkgs.nixlore.dev>
In-Reply-To: <405600.rc2094209367@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev> <405600.rc2094209367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#discussion_r2094423971
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -0,0 +1,139 @@
> [...]
> +fi
> +cat <<EOF
> +	"path": "$final_path",
> +	$(json_escape "$hash_algo"): $(json_escape "$hash"),
> +	"hash": "$(nix-hash --to-sri --type "$hash_algo" "$hash")"
> +}
> +EOF
> +# vim: noet ci pi sts=0

Jien. Unprefixed files are outside the realm of the EditorConfig, so this makes editing for (Neo)Vim users easier.

```console
$ rg "^ ?(#|;|--|//|\") vim: " --no-heading --line-number --only-matching ./{pkgs,nixos}
./pkgs/by-name/at/atf/pr-85.patch:1164: # vim: 
./pkgs/by-name/sk/skia-aseprite/update.sh:5:# vim: 
./pkgs/tools/misc/anystyle-cli/anystyle.gemspec:52:# vim: 
./pkgs/applications/editors/vim/macvim.patch:52: " vim: 
./pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool:2:# vim: 
./pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd:349:; vim: 
./pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template:1:# vim: 
./pkgs/applications/networking/cluster/terraform-providers/update-provider:4:# vim: 
./pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c:79:// vim: 
```

Not the most common, but these directives exists in Nixpkgs. Patches don’t really count, but many are extension-less script like this—either at the top or bottom of the file.
