From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/geoclue2: not working because Mozilla Location Service is retiring
Date: Tue, 03 Dec 2024 08:56:50 +0000
Message-ID: <321121.c2513910396@nixpkgs.nixlore.dev>
In-Reply-To: <321121@nixpkgs.nixlore.dev>
References: <321121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321121#issuecomment-2513910396
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out https://reallyfreegeoip.org/ with the promise to be always free without tokens or auth. The API endpoint https://reallyfreegeoip.org/json/ seems to give a lot of details.

However, I enabled it with `services.geoclue2.geoProviderUrl = "https://reallyfreegeoip.org/json";` but it fails with:

```
dic 03 09:54:03 yajothink .geoclue-wrappe[30661]: json_object_get_object_member: assertion 'node != NULL' failed
dic 03 09:54:03 yajothink .geoclue-wrappe[30661]: json_object_get_double_member: assertion 'object != NULL' failed
dic 03 09:54:03 yajothink .geoclue-wrappe[30661]: json_object_get_double_member: assertion 'object != NULL' failed
dic 03 09:54:03 yajothink .geoclue-wrappe[30661]: json_object_get_double_member: assertion 'node != NULL' failed
```

Is there some way to wire that service with geoclue2? ([Reported upstream](https://gitlab.freedesktop.org/geoclue/geoclue/-/issues/186#note_2684460) FWIW)
