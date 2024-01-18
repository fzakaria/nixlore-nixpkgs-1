From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 20:00:47 +0000
Message-ID: <281576.rc1457922396@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457602266@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457602266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457922396
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh

Oh, it's about having a composed command added to `postFixupHooks`, such as:

```
postFixupHooks+=("autoFixElfFiles addDriverRunpath")
```

? (by the way, it's not a partially applied function, `autoFixElfFiles addDriverRunpath` is a full command in itself). I see, then what about doing what Connor did initially, that is just wrapping this in a separate function:

```bash
action() {
  autoFixElfFiles addDriverRunpath
}
```

Honestly, I think it doesn't make any difference conceptually: deep down, everything are strings, that might be expanded as commands or not. I mean, I don't think there's more of a notion of function in `postFixupHooks+=(action)`, `action` is also a string in an array that will be expanded at some point. But if it's the culprit, I can surely wrap those as independent functions, for sure!
