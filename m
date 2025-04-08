From: "jonner16" <jonner16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncu (nsight_compute) fails in finding nsight-compute directory
Date: Tue, 08 Apr 2025 00:41:14 +0000
Message-ID: <288059.c2784945853@nixpkgs.nixlore.dev>
In-Reply-To: <288059@nixpkgs.nixlore.dev>
References: <288059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288059#issuecomment-2784945853
X-GitHub-Login: jonner16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get past this by doing
`nix-store -q --referrers /nix/store/some-hash-nsight_compute-bin`
which revealed two paths. One with `-bin` and one without
```
/nix/store/some-hash-nsight_compute-2024.1.0.13-bin
/nix/store/some-other-hash-nsight_compute-2024.1.0.13
```
where
`/nix/store/some-other-hash/nsight_compute-2024.1.0.13` 
contains nsight-compute
