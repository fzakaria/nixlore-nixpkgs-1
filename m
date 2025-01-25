From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Sat, 25 Jan 2025 10:08:50 +0000
Message-ID: <373107.c2613909677@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2613909677
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new change that I made with patchcil 0.2.1 is that now it uses Native AOT for a 200% speed improvement (albeit at the cost of a 5x size increase from 704K to 3.8M).

v0.2.0:
```
  Time (mean ± σ):      3.580 s ±  0.069 s    [User: 0.959 s, System: 2.956 s]
  Range (min … max):    3.480 s …  3.846 s    50 runs
```

v0.2.1 (No AOT):
```
  Time (mean ± σ):     807.8 ms ±  36.0 ms    [User: 562.5 ms, System: 275.0 ms]
  Range (min … max):   755.7 ms … 913.4 ms    50 runs
```

v0.2.1 (AOT):
```
  Time (mean ± σ):     413.4 ms ±  16.6 ms    [User: 170.4 ms, System: 240.3 ms]
  Range (min … max):   389.8 ms … 478.4 ms    50 runs
```
