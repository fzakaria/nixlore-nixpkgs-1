From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zulu: add version check in passthru.tests
Date: Wed, 02 Jul 2025 16:54:52 +0000
Message-ID: <421637.rc2180551519@nixpkgs.nixlore.dev>
In-Reply-To: <421637.patch.93cc932ee66d@nixpkgs.nixlore.dev>
References: <421637@nixpkgs.nixlore.dev> <421637.patch.93cc932ee66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421637#discussion_r2180551519
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -141,6 +141,18 @@ let
> [...]
> +      # Our Zulu 23 package is a special case (and should be deleted as it is End-of-Life)
> +      expected_version=$(if [[ "${dist.jdkVersion}" == 23* ]]; then echo 23; else echo "${dist.jdkVersion}"; fi)
> +      echo "Output is: $output"
> +      echo "$output" | grep -q "$expected_version"
> +      echo "$output" | grep -q "OpenJDK"
> +      echo "$output" | grep -q "Zulu"
> +    '';
> +

Nit: you don't need to hand-roll your own bash script here. See https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/testers.chapter.md:

```suggestion
  passthru.tests.version = testers.testVersion {
    package = jdk;
    command = "java -version";
    version = ''openjdk version "${if lib.versions.major version == "23" then "23" else version}"'';
  };
```

This does have some subtle differences though:
- It won't look for `OpenJDK` or `Zulu`
- It doesn't get run unless done so explicitly with `nix-build -A zulu.passthru.tests`
