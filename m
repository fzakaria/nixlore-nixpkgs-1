From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Sun, 12 Nov 2023 14:08:25 +0000
Message-ID: <267048.r1726267225@nixpkgs.nixlore.dev>
In-Reply-To: <267048@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#pullrequestreview-1726267225
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix. Instead of using the echo command, it feels more straight forward to just write to the pipe directly. While this can in theory block, the default pipe buffer should be big enough for our relatively short input do be submitted in just one write system call. If that wasn't the case we would have to worry about the stack size used to pass argv as well.
