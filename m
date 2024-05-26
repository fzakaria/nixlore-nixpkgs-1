From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sun, 26 May 2024 18:50:22 +0000
Message-ID: <314450.c2132355144@nixpkgs.nixlore.dev>
In-Reply-To: <314450@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#issuecomment-2132355144
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For rocm would I just change the package to be koboldcpp-rocm when rocmSupport is enabled?

`src = fetchFromGitHub` would just be conditional

Maybe something like this?

```nix
src = if rocmSupport then srcROCm else srcDefault;

srcDefault = fetchFromGitHub {
  owner = "LostRuins";
  repo = "koboldcpp";
  rev = "refs/tags/v${version}";
  sha256 = "sha256-LAAINN49gjJPye3rfbA8oh29/qcVVk99SSRZD8WQNKQ=";
};

srcROCm = fetchFromGitHub {
  owner = "YellowRoseCx";
  repo = "koboldcpp-rocm";
  rev = "refs/tags/v${version}.yr1-ROCm";
  sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
};
```
