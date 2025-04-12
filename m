From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Sat, 12 Apr 2025 20:34:17 +0000
Message-ID: <394028.c2799029737@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2799029737
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just responding to a few of the comments here... 

The option in its current form does not do what the option name reads: to enable the program chromium. Every other `programs.*` option installs the actual package corresponding to the name as it reads. This option is the only exception.

So no, I do not think there should be an `enableBrowser` option to further cement the obtuse naming here.

If anything, this option should be repurposed to install chromium. And either the chromium policies are set up as well through the same option or a separate option like `programs.chromium.policies.enable`. To be fair, most `programs.*` will do a little more than just install the package to make it set up properly. So I can see how setting up policies could be done in the existing `programs.chromium.enable` option as long as it installs chromium. And I can also see the reality of having a separate policies option if this really isn't the de-facto case orsane defaulf for most users of chromium.
