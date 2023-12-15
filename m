From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 14:57:41 +0000
Message-ID: <272380.c1858014766@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858014766
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what happens if a malicious contributor edits the "lockfile" so that it pulls in a malicious dependency?

Good question @fgaz. To inconspicuously add a malicious dependency you would either have to add it to the Maven repos the program uses (this is sadly possible), or create a new top-level key in `deps.json` (which is relatively easy to spot in review, but can just as easily go past the eyes of the maintainers). The build won't fail, as Gradle *essentially* doesn't have dependency verification (I'm saying essentially because it does have a feature called dependency verification, which is optional and thus completely useless). I guess it's better to make attempting to recreate this file part of review guidelines, maybe even add this as a comment to the start of each deps.json file:

```json
{
  "!comment": "Please read the nixpkgs manual section on reviewing Gradle packages",
  "https://jcenter.bintray.com": {
  ...
}
```

```nix
let
  text = builtins.readFile data;
  data = assert lib.take 2 (lib.splitString "\n" text) == [
    "{"
    ''  "!comment": "Please read the nixpkgs manual section on reviewing Gradle packages",''
  ]; builtins.removeAttrs (builtins.fromJSON text) [ "!comment" ];
in
  ...
```

What do you think of this solution?
