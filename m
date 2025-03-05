From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 05 Mar 2025 15:48:20 +0000
Message-ID: <362414.rc1981694403@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r1981694403
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,808 @@
> [...]
> +          -e "/bazel_build /a\  --tool_java_language_version=21 \\\\" \
> +          -e "/bazel_build /a\  --java_language_version=21 \\\\" \
> +          -e "/bazel_build /a\  --extra_toolchains=@bazel_tools//tools/jdk:all \\\\" \
> +          -e "/bazel_build /a\  --vendor_dir=../vendor_dir \\\\" \
> +          -e "/bazel_build /a\  --repository_disable_download \\\\" \
> +          -e "/bazel_build /a\  --announce_rc \\\\" \
> +          -e "/bazel_build /a\  --nobuild_python_zip \\\\" \
> +          -e "/bazel_build /a\  --features=-module_maps --host_features=-module_maps \\\\" \

I found that for what's been ailing me trying to build the _Abseil_ library within Bazel on macOS, just including `--host_features=-module_maps` in my _.bazelrc_ finally got it all to work.

Thank you so much, Dmitry!
