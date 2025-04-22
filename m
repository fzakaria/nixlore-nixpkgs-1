From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: add timeout to requests
Date: Tue, 22 Apr 2025 14:42:24 +0000
Message-ID: <400738.c2821567915@nixpkgs.nixlore.dev>
In-Reply-To: <400738@nixpkgs.nixlore.dev>
References: <400738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400738#issuecomment-2821567915
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should also lower the retry count to something like 3

let's say we have these values
connect_timeout = 2
read_timeout = 10
retry_count = 3
backoff_factor = 0.5


If I unplug my network cable while downloading it's going to wait
10 + 0.5 + 2 + 2*0.5 + 2 = 15.5 seconds

I think it's plenty of time.

Now that I have done the research, I will open a PR that also improves how the exceptions are hoisted out from the workers, because it's pretty broken right now.
