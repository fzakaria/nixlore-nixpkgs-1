From: "unkn" <unkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Wed, 16 Oct 2024 21:21:11 +0000
Message-ID: <348903.c2417988004@nixpkgs.nixlore.dev>
In-Reply-To: <348903@nixpkgs.nixlore.dev>
References: <348903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348903#issuecomment-2417988004
X-GitHub-Login: unkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be caused by https://github.com/NixOS/nixpkgs/commit/c3948c21ef00fbf8ef02f3c2922e84ba72e8a62b
It also compiles with glslang-15.0.0 (with shared libs), but haven't tested it yet.

_Later edit:_
This seems to be working
```
my_glslang = super.glslang.overrideAttrs (finalAttrs: oldAttrs: {
  version = "15.0.0";
  src = self.fetchFromGitHub {
    owner = "KhronosGroup";
    repo = "glslang";
    rev = "refs/tags/${finalAttrs.version}";
    hash = "sha256-QXNecJ6SDeWpRjzHRTdPJHob1H3q2HZmWuL2zBt2Tlw=";
  };
});

amdvlk = super.amdvlk.override {
  glslang = my_glslang;
};
```
