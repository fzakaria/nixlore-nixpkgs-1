From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama CLI Can Access Files But API Endpoint Cannot
Date: Fri, 13 Dec 2024 10:53:12 +0000
Message-ID: <364455.c2541179150@nixpkgs.nixlore.dev>
In-Reply-To: <364455@nixpkgs.nixlore.dev>
References: <364455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364455#issuecomment-2541179150
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We enable `PrivateTmp` because services tend to leak random things into `/tmp`, that should not be available to other services. You are of course free to opt out of that, but please try `ReadWritePaths` for some other path first.
