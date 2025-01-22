From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Wed, 22 Jan 2025 21:15:37 +0000
Message-ID: <375175.c2608286321@nixpkgs.nixlore.dev>
In-Reply-To: <375175@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#issuecomment-2608286321
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I missed the error:
```
 42/724 Test  #31: mullapudi2016_reorder ......................................***Failed  Required regular expression not found. Regex=[Success!
]  3.68 sec
Autoscheduler time (2) is slower than expected:
======================
Manual time: 7.72782ms
Auto time: 17.3505ms
======================
```

So it looks like a flaky test because it can fail if the builder is too slow.
Maybe we should simply skip it...
