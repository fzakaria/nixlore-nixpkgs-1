From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 20 May 2025 07:15:16 +0000
Message-ID: <287923.c2893229936@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2893229936
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gonna be blunt, I can't see how this changes anything, is it anything more than a rename from optional to optionals? if so then idc, if someone cares enough to suggest the change then why not make it 🤷‍♀️ Thanks again undefined-landmark, youve been pushing this PR forward the most for a while now.

I believe the main benefit is that there is no type conversion with `lib.optionals` compared to `lib.optional`. So you have to explicitly set the return value to a list, instead of it implicitly being so. Might be a bit easier to read that way.
 
> @undefined-landmark If you could point me directly at the PR(s)/commit(s) youve made that should be included here I'd really appreciate that, I've been gone long enough that seemingly theres been a few and I don't wanna miss anything. I'll probably have some questions but am otherwise happy to trust your judgement, hopefully this is getting closer to merging.. lol

All my suggested changes are in this PR: https://github.com/fsnkty/nixpkgs/pull/3. The main one is the missing default value for `serverConfig`. All other changes are mainly nits and removing legacy code, eg `handleTest` like mentioned recently. The tests look to have changed a lot in the diff but that's mainly indentation.
