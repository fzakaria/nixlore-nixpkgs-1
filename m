From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a `meta.instructions` field
Date: Mon, 13 Nov 2023 20:50:19 +0000
Message-ID: <267284.c1809079774@nixpkgs.nixlore.dev>
In-Reply-To: <267284@nixpkgs.nixlore.dev>
References: <267284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267284#issuecomment-1809079774
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by other options in the module? My recommendation would be to target the package directly, not the module (a module might not even exist for this package).

Then, I agree that the instructions should not be too large… yet I still believe that it would be useful for several reasons. First, nixpkgs wants the wiki to be as small as possible, and recommends that all documentation should be moved to the manual and removed from the wiki (I don't really agree with this policy, as Arch managed to show that a wiki can be extremely complete and more helpful than a manual… but it is another topic). But adding an entry in the manual has two issues:
1. First, I would feel quite bad to add an entry in the manual for any small package in nixpkgs. Do we expect a new entry in the manual for any single package that must be added in udev? (that's a real question)
2. Even if we document any single package in the manual, the manual is surprisingly extremely hard to discover. For instance, if you type in google "nixpkgs nextcloud", there is not even a single link (at least in the first page) pointing to the manual, while the manual does contain an entry https://nixos.org/manual/nixos/stable/#module-services-nextcloud for nextcloud. I guess that maintaining a single page containing all the nixpkgs manual is a fairly bad idea when it comes to SSO, but it is another question. My hope is that the documentation (or link to documentation) should appear at least in https://search.nixos.org/packages and in the first results of any search engine. For now, the instructions in https://search.nixos.org/packages are quite misleading, as most of the time people want to install the module and not the package (but they might not even have the reflex to check if a module exists):

![image](https://github.com/NixOS/nixpkgs/assets/2164118/303d7df5-dccf-4543-8128-98f5da4e8fc1)

Also, printing the instructions when installing the software is useful to explain the user why they are doing something that is unlikely to work, and what they should do instead to get it working (personally, my first reflex when installing a software is to… install it, as it is what anyone would do on a standard distribution, not trying to search in the manual if there is something written about it).
4. The fact that the documentation for the module is located in a different file than the derivation makes it also harder to discover, and write (you need to go to another folder, create a new file, remember the DocBook XML syntax, check if it compiles using some magic validation tools… way more complicating that adding a basic meta line).

So at least adding in the meta a link to the documentation in the manual would be a first step towards discoverability of documentation, if there is a clear policy saying that any package that uses udev should get a new entry in the manual.

Also, I don't quite agree with  comment in a source-code is of no use to a user since users are not expecting to read the source code.
