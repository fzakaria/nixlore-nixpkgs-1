From: "nilp0inter" <nilp0inter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Sun, 23 Mar 2025 19:16:08 +0000
Message-ID: <382756.c2746375137@nixpkgs.nixlore.dev>
In-Reply-To: <382756@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#issuecomment-2746375137
X-GitHub-Login: nilp0inter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pseudocc,

I wanted to share an experiment I conducted to streamline the package compilation process as suggested by @SuperSandro2000. Here's what I did:

1. I added `"firmware"` to the list of outputs in the package configuration.

2. I modified the `postPatch` section to include the following:
   ```bash
   substituteInPlace firmware/CMakeLists.txt \                      
     --replace-fail "DESTINATION /lib/firmware/updates/intel/vpu/" \
     "DESTINATION $firmware/lib/firmware/intel/vpu/"
   ```

3. I removed the `installPhase`, compiling the whole package in a single step.

I hope this approach might be helpful as we work towards refining the packaging process.
