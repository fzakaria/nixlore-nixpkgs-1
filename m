From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Sun, 17 Dec 2023 20:46:11 +0000
Message-ID: <273453.rc1429269589@nixpkgs.nixlore.dev>
In-Reply-To: <273453.patch.15a643171de0@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev> <273453.patch.15a643171de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#discussion_r1429269589
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-run/package.nix b/pkgs/by-name/xw/xwayland-run/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/wlheadless-run \
> +      --prefix PATH : ${lib.makeBinPath [ weston cage gnome.mutter ]}
> +    wrapProgram $out/bin/xwayland-run \
> +      --prefix PATH : ${lib.makeBinPath [ xwayland ]}
> +    wrapProgram $out/bin/xwfb-run \
> +      --prefix PATH : ${lib.makeBinPath [ weston cage gnome.mutter xwayland ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath (compositors ++ [ xwayland ])}
```
