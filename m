From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Thu, 19 Dec 2024 12:53:33 +0000
Message-ID: <359145.c2553794826@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2553794826
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussions with some other Nix people at Tweag, the conclusion is:

- This endianness change behaviour should probably not count as an issue in Nix but more as one of the peculiar differences between Linux and Darwin at the same level as the case sensivity stuff.

- The best way to move forward for the current PR is with explicit conversion of the two files in question, because this is what shows best the source of differences, where two different hashes for Darwin and Linux would just be saying “somehow they're different”.

@nartsisss> Are you happy to proceed with something in the lines of https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2545017512? I am otherwise happy to write it down, if you prefer.

@infinisil> Should we try to write anywhere about this UTF-16 endianness peculiarity that differentiate Linux and Darwin? I'm just hoping to maybe save another poor engineer some time in the future.
