From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Thu, 11 Jul 2024 20:19:48 +0000
Message-ID: <326345.c2223853229@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2223853229
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, the reason `dotnet pack` is nondeterministic is that when they made it so, they hit an absolutely hilarious error case which even I, jaded after six years of dealing with NuGet, would never have imagined. https://github.com/NuGet/Home/issues/8603 

Basically, we should check empirically that the nondeterminism fix doesn't break `dotnet restore` for computers which are in time zones at a positive offset from UTC.
