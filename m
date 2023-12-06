From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 06 Dec 2023 10:44:20 +0000
Message-ID: <272380.c1842623301@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1842623301
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to get rid of `# perl code mavenizes pathes` indeed 😀

> although the official lockfile format is very bad

Are there some improvements that could be suggested to the upstream, or is the format hopelessly bad?

> As the lockfiles' size is quite significant, is there a way to make it noticeably smaller (i.e. 30%+)? Maybe a postprocessing script to put deps with a common prefix (e.g. from the same Gradle repo) to the same attrset?

Would this sort of change be simple enough to implement in the proxy directly? Change the type of `Pages` to
```rust
struct Pages(BTreeMap<String, BTreeMap<String, Page>>);
```
so that the first level is the URL scheme+authority:
```json
{
 "https://jcenter.bintray.com": {
  "com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.jar": {
   "sha256": "dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc="
  },
  "com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.pom": {
   "sha256": "GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
  },
  "com/google/code/gson/gson-parent/2.9.1/gson-parent-2.9.1.pom": {
   "sha256": "fKCEXnNoVhjePka9NDTQOko3PVIPq5OmgDGK1sjLKnk="
  }
 }
}
```
In this tiny sample it saves about 8%, which is pretty far from the desired 30%+ 😦
