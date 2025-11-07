From: "federkamm" <federkamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Fri, 07 Nov 2025 20:43:27 +0000
Message-ID: <360320.c3504856956@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-3504856956
X-GitHub-Login: federkamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still current? stumpwm builds fine with current sbcl on x86_64:
````nix
with import <nixpkgs> {};
stumpwm.override { 
  sbcl = sbcl_2_5_7.withPackages (ps: with ps; [
    alexandria cl-ppcre clx fiasco
  ]);
}
````

should it be unpinned?
