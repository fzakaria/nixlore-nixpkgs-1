From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: Init at v5.1.3
Date: Sun, 31 Mar 2024 16:41:45 +0000
Message-ID: <275577.rc1545733551@nixpkgs.nixlore.dev>
In-Reply-To: <275577.rc1536659092@nixpkgs.nixlore.dev>
References: <275577@nixpkgs.nixlore.dev> <275577.rc1536659092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275577#discussion_r1545733551
X-GitHub-Login: dmadisetti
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

Not ideal but looks like in the same vein as
   "test_Text2Color"
    "test_PointCloudDot"
    "test_Torus"
above

 I'd be OK with this as long as you leave a comment such that future maintainers can try to shrink failing_tests (e.g. Failure likely due to tolerance difference, consider removing in future updates as dependencies synchronize)
