From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Wed, 24 Apr 2024 21:24:04 +0000
Message-ID: <271307.c2075872895@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2075872895
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `includeFile` doesn't receive `components` (or some other way to get the parent dir name of a file) then this is no more useful to me than the existing `fileFilter`.

To reiterate, my use case is "select any  `*.rs` file iff it is inside a folder named `bin`".

I thought the main reservation is the performance footgun for use cases that could be much better solved in a different way - with the proposed `directoryFilter` it will still be possible to do something stupid, but the performance characteristics would be blindingly obvious with this API in a way that it isn't with the `fileFilter`
