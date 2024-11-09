From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Sat, 09 Nov 2024 11:56:34 +0000
Message-ID: <353513.c2466187352@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#issuecomment-2466187352
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Do we have any options to not commit a 70k lines json? 😅
> > 
> > It seems like the content is trivial too. Could it be possible to compute the content as good as possible during the build if this file is needed. I guess it is there for maintaining custom redirects. But it should be possible to only maintain what actually needs to be customized.
> 
> I don't love that we're adding huge files when nixpkgs size is a growing concern; this is why a lot of effort went into making sure we have the most minimum diff.
> 
> We're compelled to storing all identifiers as its static data we cannot infer in the NRD's build process itself. One way to do it would be to check the base/parent commit, but that has its own issues; some that I can remember off the top of my head:
> - Non-trivial overhead to contributors who'll have to run external command(s) after each change.
> - Unsure how feasible is it to develop a CI check for this; and if there isn't one, contributors and reviewers are certainly going to forget to run such a command if there's no error to yell at them.
> 
> An alternative that was considered was storing each identifier as a file instead of a key in a JSON. We chose not to go that route as it would lead to having 20,000+ files as of 24.05.

I want to look into those details more closely. I am concerned about the size of the File. And huge diffs cluttering git. Please give me some time i ll do it then next days and provide alternatives If i find any
