From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:33:51 +0000
Message-ID: <346043.rc1786941204@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786941204
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1567,231 +873,79 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> +                        hatch-vcs = superPython.hatch-vcs.overrideAttrs { doInstallCheck = false; };
> +                        markdown-it-py = superPython.markdown-it-py.overrideAttrs { doInstallCheck = false; };
> +                        mdit-py-plugins = superPython.mdit-py-plugins.overrideAttrs { doInstallCheck = false; };
> +                        myst-parser = superPython.myst-parser.overrideAttrs { doInstallCheck = false; };
> +                      }
> +                    );
> +                  };
> +                });

What, you don’t want ffmpeg 7 in the Darwin bootstrap? 🙃

I really wish there were a better way of splitting out documentation without relegating it to a separate derivation.
