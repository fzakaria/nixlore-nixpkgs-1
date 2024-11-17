From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Sun, 17 Nov 2024 12:49:28 +0000
Message-ID: <355723.rc1845447201@nixpkgs.nixlore.dev>
In-Reply-To: <355723.patch.fb2deacbba46@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev> <355723.patch.fb2deacbba46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#discussion_r1845447201
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/nix-build-bazel-package-hacks.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/nix-build-bazel-package-hacks.patch
> @@ -1,46 +1,37 @@
> [...]
> - 
> -       /* At this point: This is a force fetch, a local repository, OR The repository cache is old or
> -@@ -610,11 +600,12 @@ public final class RepositoryDelegatorFunction implements SkyFunction {
> -         builder.append(escape(key)).append(" ").append(escape(value)).append("\n");
> +-              .setExcludeFromVendoring(excludeRepoFromVendoring)
> ++              .setDigest(digestWriter.writeMarkerFile(Collections.emptyMap()))
> +               .build();
> +         }

Have you tested if the patch works? It seems to generate an extra scope:

```java
if (shouldUseCachedRepos(env, handler, repoRoot, rule)) {
  {
    // Nix hack: Always consider cached dirs as up-to-date
    return RepositoryDirectoryValue.builder()
        .setPath(repoRoot)
        .setDigest(digestWriter.writeMarkerFile(Collections.emptyMap()))
        .build();
  }
}
```

Does this actually return from the function or just from the scope (not really familiar with Java)?
