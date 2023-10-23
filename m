From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 10:15:25 +0000
Message-ID: <262731.c1774867437@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1774867437
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how does everyone feel about having to specify a filename? is this easy for users to understand? would it be useful to put a priority inside the options itself instead of having to specify a filename? usually i don't care about filename so this could get tedious
> 
> ... or not? any opinions?

I have quite a strong opinion about this. We already have a very similar API in other systemd services (at least sysupdate and repart) where you have to specify the filename. Usually you don't have to care about the filename (as you often don't need ordering) but when you want to, or need to, you can with this API. Generally we try to stay close to the way upstream systemd works and if you read the systemd manpages (which you have to if you want to use tmpfiles) this API should make a lot of sense.
