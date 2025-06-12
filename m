From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] linphone: 5.1.2 -> 5.2.6
Date: Thu, 12 Jun 2025 11:35:57 +0000
Message-ID: <414360.c2966290642@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360#issuecomment-2966290642
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes so far look fine to me!
> 
> But I'm not seeing any changes to the Linphone desktop derivation. Are you still working on that, or are you only interested in updating the Linphone SDK ?

Thank you for the review, and thanks for the ping :) I've got distracted and I forgot to write a comment.

So, I would like to update Linphone to 6.x, but I figured there are lots of changes in between. So I decided to update to 5.2.6 first and then go from there. I had hopes that's a bit easier, but there are different barriers :D 

I've figured out that updating libraries created by the Linphone project (e.g. belle-sip, belr, ortp) works just by using the lowest tag that all have in common. All packages using bctoolbox depend on its dependencies as well and thus I've moved them to propagatedBuildInputs. Will add that to the commit message later.

Thanks to Debian I was able to update mediastreamer. They apply quite a lot of patches at various packages. I still want to look into them and see if they are useful for us too. I didn't have time so far though.

Now, the current barrier is updating the package `mediastreamer-openh264`, which is a dependency of the linphone-desktop package. AFAIUI, at the moment it's built as a plugin and somehow it's hooked up to mediastreamer. With the Linphone 5.2.6 SDK, mediastreamer-openh264 looses the ability to be built as a shared library in [this commit](https://gitlab.linphone.org/BC/public/msopenh264/-/commit/fd732b1e916a8ba507b63f5dca6e50880e199952#9a2aa4db38d3115ed60da621e012c0efc0172aae_37_37) since the option `ENABLE_SHARED` gets removed.

I'm stuck and not sure how to continue from here. Do you have any suggestion?
