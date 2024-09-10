From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Tue, 10 Sep 2024 15:18:32 +0000
Message-ID: <338264.c2341228799@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2341228799
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried adding a vendor "rotation" through all the platforms:
```
      for platform in linux_x86_64 linux_arm64 darwin_x86_64 darwin_arm64
      do
        ${bazelFhs}/bin/bazel --server_javabase=${runJdk} vendor \
        --curses=no \
        --vendor_dir ../vendor_dir \
        --verbose_failures \
        --experimental_strict_java_deps=off \
        --strict_proto_deps=off \
        --tool_java_runtime_version=local_jdk_21 \
        --java_runtime_version=local_jdk_21 \
        --tool_java_language_version=21 \
        --java_language_version=21 \
        --host_platform=@rules_go//go/toolchain:$platform \
        --platforms=@rules_go//go/toolchain:$platform
      done
```

Notably, I get the same SHA as the x86_64-linux built here.

```
bazelDeps> installPhase completed in 1 minutes 18 seconds
error: hash mismatch in fixed-output derivation '/nix/store/qhw8f4qjv1l2ssdk27v8g8rwgn4yy2hf-bazelDeps.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-P3AvZq3cUon0KtJhOY0iiLJItLNUyAfcufeJo+YZQ48=
```

So I have a feeling there are two separate issues:
- time-based issue caused by new golang versions, spiking the versions file they fetch
- platform-based issue between darwin and linux, due to who-knows-what.

The former I can fix, the latter I can test to see.
