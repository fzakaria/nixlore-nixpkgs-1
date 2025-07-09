From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 16:56:41 +0000
Message-ID: <423642.c3053357479@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#issuecomment-3053357479
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some design decisions need to be made, which I am summarizing here rather than having them in the review comments:

1. Should the user have `run0` in the path by default, even when the `security.run0` module is not enabled.

2. If yes for point 1, (a) is the current behaviour of an unconfigured run0 which is "no error message on console, $? negative, errors in journal" acceptable as the default UI/UX, 
OR 
(b) should it print an error message for eg. "Run0 must be enabled with security.run0.enable" in red. (similar to `timedatectl set-timezone` invocation)

3. If no for point 1, what is the strategy for removing it from path? Some i can think of:
  - Current: remove the symlink from systemd derivation in install phase
  - Patch meson build script to not make the symlink.
  - Something else
 
4. What is the strategy for achieving 2(b)?
   - Add patches to systemd's meson setup to make run0 a symlink to a bash script by default
   - Something with meta.priority
   - Something else.
   
My opinion is:
1. No
2. N/A
3. Either current solution or patching meson scripts
4. N/A
   
   cc: @SigmaSquadron
