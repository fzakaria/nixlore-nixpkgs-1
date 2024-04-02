From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx is broken with uvicorn >0.25
Date: Tue, 02 Apr 2024 03:13:13 +0000
Message-ID: <298719.c2030997013@nixpkgs.nixlore.dev>
In-Reply-To: <298719@nixpkgs.nixlore.dev>
References: <298719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298719#issuecomment-2030997013
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it sounded like setting some environment variables also fixes this

As best as I can tell, what happened is that Uvicorn now prefixes all requests made to Paperless with the `PAPERLESS_FORCE_SCRIPT_NAME` (previously, `/paperless/blahblah` would be rewritten to `/blahblah` but now it's not), this rewriting is now supposed to be done on Paperless's end (for spec reasons I guess). Which means that you can't fix this with an environment variable, and they are going to be pinning Uvicorn to 0.25 until they do a (potentially) sizeable rewrite.
