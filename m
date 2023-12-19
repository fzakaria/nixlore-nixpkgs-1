From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: parametrize cudnn
Date: Tue, 19 Dec 2023 11:53:44 +0000
Message-ID: <264710.c1862620589@nixpkgs.nixlore.dev>
In-Reply-To: <264710@nixpkgs.nixlore.dev>
References: <264710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264710#issuecomment-1862620589
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the second thought, it's kind of by design we don't pass internal cudaPackages' attributes as individual arguments: `cudaPackages.overrideScope'` is generally preferred to ensure consistency.

In this particular case, we could move `cudnnAttribute` up from let-in into the argument list
