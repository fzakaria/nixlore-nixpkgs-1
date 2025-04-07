From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron_{33,34}: fix build by adding patch to use adler2 lib
Date: Mon, 07 Apr 2025 13:30:40 +0000
Message-ID: <396606.c2783353628@nixpkgs.nixlore.dev>
In-Reply-To: <396606@nixpkgs.nixlore.dev>
References: <396606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396606#issuecomment-2783353628
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO this patch belongs in the chromium generic builder because it's not an electron-specific patch: if we wanted to build an slightly older chromium, we'd need this patch in the generic builder. Though I understand that also having to deal with electron is annoying.
> 
> Btw, is my understanding correct, that there's only one version of normal chromium in the repo at one time, but the generic builder has a lot of optional logic currently only utilized by electron, because it's the only thing using older versions than the normal chromium package?

Let's discuss this sometime else instead of further blocking this PR targeted at staging-next.
I do not have spoons for this right now.
I would prefer if we keep this patch in electron and out of chromium for now. Consider this a proof of concept. It's likely this turns out to be not a viable solution for the issues around chromium+electron in nixpkgs in the bigger sense, but we will see.

To respond to you to what reads to me like a concern, nonetheless:

`electron-source` is the only consumer of the chromium version conditionals in `chromium.mkDerivation` because electron is the only thing that is based on EOL versions of chromium stable.
You literally get an eval warning when you remove an electron version, e.g. because it went EOL, telling you what version conditionals are no longer needed and that those can be safely removed now. 
`chromium.mkDerivation` does not actively support building EOL chromium (besides of what electron needs), because nixpkgs does not build EOL chromium stable releases.
I would argue chromium.mkDerivation is not a "generic builder". Its API is neither stable nor public. It's vanilla `chromium`, `ungoogled-chromium`, `chromedriver` (vanilla chromium with a different ninja target) and electron.
Moving this patch out of chromium to electron does not suddenly break other `chromium.mkDerivation` consumers. This patch is specific to electron this way.

Do not expect staging-next to wait indefinitely for this fix.
Electron is, unlike `chromium`, not a channel blocker (which I find a bit weird personally, but that is a different story) and electron was left broken by staging cycles multiple times in the past.
