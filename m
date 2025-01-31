From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.1.4 -> 7.1.6a
Date: Fri, 31 Jan 2025 03:01:18 +0000
Message-ID: <376135.c2626198669@nixpkgs.nixlore.dev>
In-Reply-To: <376135@nixpkgs.nixlore.dev>
References: <376135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376135#issuecomment-2626198669
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest virtualbox cannot fetch kvm patch properly.

```
trying https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20241220/kvm-backend-7.1.6-dev-20241220.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download virtualbox-7.1.6-kvm-dev-20241220.patch from any mirror
```

I think the url to the patch should be https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20241220/kvm-backend-7.1.4-dev-20241220.patch, and maybe the version of kvm variant should be pinned too if the patch doesn't apply to the latest version.
