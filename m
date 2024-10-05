From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Sat, 05 Oct 2024 19:55:02 +0000
Message-ID: <346680.c2395172894@nixpkgs.nixlore.dev>
In-Reply-To: <346680@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#issuecomment-2395172894
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new package by @pineapplehunter uses the `package` target which bundles in other targets, including fcitx5, ibus and emacs:

[`mozc/src/unix/BUILD.bazel`](https://github.com/google/mozc/blob/ace314567109cbc30dc336fb27844dacff782dd9/src/unix/BUILD.bazel#L86-L97)

```bazel
genrule(
    name = "package",
    srcs = [
        ":icons",
        "//gui/tool:mozc_tool",
        "//server:mozc_server",
        "//unix/emacs:mozc_emacs_helper",
        "//unix/ibus:gen_mozc_xml",
        "//unix/ibus:ibus_mozc",
        "//unix/emacs:mozc.el",
        "//renderer/qt:mozc_renderer",
    ],
```

So it's just a lot more convenient now.

As for @mikunimaru's concerns, the original PR was actually built using `google/mozc` from the start (for `mozc_server`). I've daily-driven it since then and I have yet to see any issues, so incompatibility shouldn't be a concern. It's also how the [AUR package](https://aur.archlinux.org/packages/fcitx5-mozc-ut) is built, which is what I based my PR on.
