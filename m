From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psst: Fix autoupdate script
Date: Sat, 16 Mar 2024 16:01:31 +0000
Message-ID: <296428.c2002030062@nixpkgs.nixlore.dev>
In-Reply-To: <296428@nixpkgs.nixlore.dev>
References: <296428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296428#issuecomment-2002030062
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is, that the version on master is unstable-2024-03-04, which is higher than the actual version of 2024-02-11, so fixing that would imply a downgrade. I\m not sure if this works or is allowed.

As for using the same logic to retrieve the date in both cases: I decided not to do that because it would require two network calls instead of one. But I can change this. 

Edit: I downgraded the version, assuming this is not a problem. Also after thinking about it, I agree, that it makes the script less complex if we use the same logic to get the commit date and also changed that, at the cost of a second network call.
