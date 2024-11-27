From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Declare attrpaths using attrset nesting
Date: Wed, 27 Nov 2024 22:25:15 +0000
Message-ID: <359668.c2504898887@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668#issuecomment-2504898887
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, but not the conversions back and forth between lists and attrsets.
The natural representation for these things is actually attrsets, and I would expect something _thoroughly_ attrset-based to be _more_ efficient than the status quo.
However, this implementation of the idea just adds a layer on top of the existing, not-so-great implementation.
If anything, the list-based interface should be implemented using the attrset-based one, but it's probably more efficient to keep both around, both in terms of human effort, as well as eval performance.
