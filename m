From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: Init at v5.1.3
Date: Sat, 23 Mar 2024 20:48:09 +0000
Message-ID: <275577.rc1536690562@nixpkgs.nixlore.dev>
In-Reply-To: <275577.rc1536659092@nixpkgs.nixlore.dev>
References: <275577@nixpkgs.nixlore.dev> <275577.rc1536659092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275577#discussion_r1536690562
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/failing_tests.nix b/pkgs/applications/video/manim/failing_tests.nix
> @@ -64,6 +64,16 @@
> [...]
> +  # test_ImplicitFunction[/test_implicit_graph] failing with:
> +  # E           AssertionError:
> +  # E           Not equal to tolerance rtol=1e-07, atol=1.01
> +  # E           Frame no -1. You can use --show_diff to visually show the difference.
> +  # E           Mismatched elements: 1185[/633] / 1639680[/1639680] (0.0723[/0.0386]%)
> +  # E           Max absolute difference: 125[/121]
> +  # E           Max relative difference: 6.5[/1]
> +  "test_ImplicitFunction"

I don't really know, but I think that one of the changed dependencies had a breaking change in how they calculated tolerances. I _hope_ that we just get away with ignoring it, considering that the pr, that fixes should fix that upstream, is already merged (and we just have to wait for the next release).
