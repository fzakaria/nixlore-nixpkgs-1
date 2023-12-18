From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Mon, 18 Dec 2023 19:52:27 +0000
Message-ID: <262152.rc1430585123@nixpkgs.nixlore.dev>
In-Reply-To: <262152.rc1378345773@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.rc1378345773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1430585123
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,603 @@
> [...]
> +  #build --tool_java_runtime_version=local_jdk
> +  #build --java_runtime_version=local_jdk
> +  #build --repo_env=JAVA_HOME=${buildJdk}${if isDarwin then "/zulu-11.jdk/Contents/Home" else "/lib/openjdk"}
> +
> +  bazelRC = writeTextFile {
> +    name = "bazel-rc";
> +    text = ''
> +      startup --server_javabase=${buildJdk}

Fixed, and tested that it works.
@avdv , you might be interested in [`2a4700c` (#262152)](https://github.com/NixOS/nixpkgs/pull/262152/commits/2a4700c48be3c6b58e06fc31a78924fe643a6bae) (not a proper fix, just a test based on your discovery
