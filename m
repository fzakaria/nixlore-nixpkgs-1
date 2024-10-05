From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Sat, 05 Oct 2024 19:08:07 +0000
Message-ID: <346680.r2350062755@nixpkgs.nixlore.dev>
In-Reply-To: <346680@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#pullrequestreview-2350062755
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this PR over more than a year (!)! I don't know bazel and fcitx that much so I'll just comment on the ibus integration. The integration here is tight and exactly what I imagined when I made my comments.

The old PR https://github.com/NixOS/nixpkgs/pull/251706 packaged google/mozc with the [`bazelTargets`](https://github.com/NixOS/nixpkgs/pull/251706/files#diff-9ea6da0925d58341e683a6b87b31ec82026b4aba5f1224112276577c09bda327R147-R150)

```nix
bazelTargets = [
  "server:mozc_server"
  "gui/tool:mozc_tool"
];
``` 

I proposed in https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2089956126 to remove this in favor of re-using `ibus-engines.mozc`.

> It seems possible to expose one `mozc` derivation packaging google/mozc and use this for both `ibus-engines.mozc` and `fcitx5-mozc` to prevent redundancy and simplify maintenance.

but was shot down by @mikunimaru in https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2089583952 and https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2090195680.

Also you mentioned in https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2119155279

> As for the ibus stuff, I'm not really sure since I never used it. But theoretically it should be possible to share the mozc package between it, by making the right overrides to the `bazelTargets`.

That seems to have happened in this PR, now that mozc is no longer being re-packaged (the first two commits rename ibus-mozc to mozc and expose mozc-ut at the top level). But the `bazelTargets` of current mozc is different than the mozc packaged in the old PR.

https://github.com/NixOS/nixpkgs/blob/bc947f541ae55e999ffdb4013441347d83b00feb/pkgs/by-name/mo/mozc/package.nix#L63

What changed in the derivation to not require overriding `bazelTargets`? And what do you think about @mikunimaru's comments about the re-use?
