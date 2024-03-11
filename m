From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Mon, 11 Mar 2024 13:20:23 +0000
Message-ID: <294516.r1927779471@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#pullrequestreview-1927779471
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like this approach, but not having a build hook does make it harder to document properly. If `canonicalize-jars-hook` needs to be deprecated, should we mark it as such? We can do this with a warning when it's being used.

It doesn't look like `canonicalize-jars-hook` made into the Nixpkgs manual, but we probably *should* document how to do this properly. This `substituteInPlace` technique could be documented in the manual, but it does seem possible a setup-hook could do this job.

All that said, I don't think the work above needs to block these changes, but we need to keep track of what's left to do.

FWIW, setup-hooks are very easy to write. In your case you'd have a script file like:
```bash
# setup-hook.sh
patchBuildXmlModTime() {
  # Fix jar timestamps for reproducibility
  substituteInPlace ${buildXmlFiles-build.xml} \
    --replace-fail '<jar ' '<jar modificationtime="0" '
}

postPatchHooks+=(patchBuildXmlModTime)
```
then you'd wrap it with some nix using something like
```nix
makeSetupHook {
  name = "patchJavaModTimeHook";
} ./setup-hook
```
