From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: enable element call
Date: Thu, 21 Nov 2024 08:41:19 +0000
Message-ID: <357511.r2450624255@nixpkgs.nixlore.dev>
In-Reply-To: <357511@nixpkgs.nixlore.dev>
References: <357511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357511#pullrequestreview-2450624255
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This feature is still in beta, IMO we should not enable it by default until it's out of beta status.
It's still possible to enable this early with something like:

```
services.nginx.virtualHosts."chat.yourdomain.com" = {
  root = pkgs.element-web.override {
    conf = {
      features = {
        feature_video_rooms = true;
        feature_group_calls = true;
        feature_element_call_video_rooms = true;
      };
    };
  };
};
```
