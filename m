From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopass-jsonapi: add native messaging manifest
Date: Sat, 15 Feb 2025 16:02:52 +0000
Message-ID: <381123.rc1957146243@nixpkgs.nixlore.dev>
In-Reply-To: <381123.patch.07d57afa9f21@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev> <381123.patch.07d57afa9f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123#discussion_r1957146243
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
> @@ -44,6 +45,47 @@ buildGoModule rec {
> [...]
> +      --print=false \
> +      --global \
> +      --libpath "$out"/lib
> +    # Set $PATH for the wrapper script manually. gopass-jsonapi's own `$PATH`
> +    # is already provided by `wrapProgram` above.
> +    sed -e '/^export PATH=/d' -i "$out"/lib/gopass_wrapper.sh
> +    wrapProgram "$out"/lib/gopass_wrapper.sh \
> +      --prefix PATH : ${lib.makeBinPath [ "\"$out\"" gnupg ]}

I think the following is quite clean and we do not need a custom option `programs.firefox.nativeMessagingHosts.gopass`:

```nix
{
  programs.firefox = {
    nativeMessagingHosts.packages = [ pkgs.gopass-jsonapi ];
  };
}
```

How about we add a custom `gopass_wrapper.sh` to nixpkgs and just `cp ./gopass_wrapper.sh "$out"/lib/gopass_wrapper.sh` it above?
