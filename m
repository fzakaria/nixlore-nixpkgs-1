From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Thu, 03 Jul 2025 18:09:12 +0000
Message-ID: <420806.rc2183451481@nixpkgs.nixlore.dev>
In-Reply-To: <420806.rc2177468401@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev> <420806.rc2177468401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#discussion_r2183451481
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FPrAzscc1ICSCQSqULaGLqG4UCq8GZU9XLV7TUSBBRM=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    find ucm2/conf.d -type f -exec install -Dm644 "{}" "$out/share/alsa/{}" \;

How about this?

```nix
{
  lib,
  symlinkJoin,
  alsa-ucm-conf,
  alsa-ucm-conf-asahi,
}:
# Proof of concept.
symlinkJoin {
  name = "alsa-ucm-with-asahi";
  paths = [
    alsa-ucm-conf
    alsa-ucm-conf-asahi
  ];
  meta = {
    description = "Two packages joined together";
    maintainers = with lib.maintainers; [ normalcea ];
  };
}
```

And here's a the file tree of the produced result:

[output.txt](https://github.com/user-attachments/files/21043241/output.txt)

afaik, no mass rebuild would occur here, EDIT: and I double checked for any conflicts or clobbing manually and there aren't any. 

I think we could just inline this into nixpkgs as the output of the `alsa-ucm-conf-asahi` attribute. That way the builder code for asahi's source stays simple and we better convey the intent to merge both packages together EDIT: since that's how upstream intends for it to be used.

> We can always iterate on other attempts later.

I prefer getting all our ducks in a row now since we are upstreaming, spot all the regressions now so we have a better idea of what's needed and what isn't.
