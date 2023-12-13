From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 13 Dec 2023 21:02:01 +0000
Message-ID: <262152.rc1425880980@nixpkgs.nixlore.dev>
In-Reply-To: <262152.rc1378345773@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.rc1378345773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1425880980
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

Not quite sure yet. I think we have issues when buildJdk != runJdk. Generated lockfiles are always empty if some versions do not align. Have to investigate still.
