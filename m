From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: rewrite assert statements with debug info
Date: Fri, 04 Oct 2024 12:44:41 +0000
Message-ID: <345948.c2393625227@nixpkgs.nixlore.dev>
In-Reply-To: <345948@nixpkgs.nixlore.dev>
References: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948#issuecomment-2393625227
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hm... it feels like this could be done with an additional library that could be used to subclass the Machine class and add such logic. This way it wouldn't further increase the existing complexity.
> 
> I don't understand what you're envisioning. Is it adding a `assert_equals` or `succeed_with_output_equals` to the Machine class, or to have the Machine class somehow rewrite the test script?

I'm looking at it from the perspective that the Machine class becomes a hairball of complexity if we pile up more and more functionality in the same class. Everything that becomes part of the `Machine` method interface will have to stick there forever, because the whole driver is used increasingly more in the industry outside the nixpkgs repo.

To avoid that, it would be great if we could add new functionality and user experience improvements in different ways, especially if the functionality is non-essential.
