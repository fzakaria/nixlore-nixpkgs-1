From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 128.0.6613.137 -> 129.0.6668.58 (Linux)
Date: Sun, 22 Sep 2024 09:33:10 +0000
Message-ID: <343552.c2366357736@nixpkgs.nixlore.dev>
In-Reply-To: <343552@nixpkgs.nixlore.dev>
References: <343552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343552#issuecomment-2366357736
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update script is fine and working as intended. But it looks like the json response for mac (https://versionhistory.googleapis.com/v1/chrome/platforms/mac/channels/stable/versions/all/releases) has the outdated version as the first element (v128, not v129) as of now, which breaks our update script, which is designed to get the version from the first element. https://github.com/NixOS/nixpkgs/blob/0c6b57f796581fcefd64ade5a688de77ffb12d47/pkgs/by-name/go/google-chrome/update.sh#L19

```json
{
  "releases": [
    {
      "name": "chrome/platforms/mac/channels/stable/versions/128.0.6613.138/releases/1726782833",
      "serving": {
        "startTime": "2024-09-19T21:53:53.861998Z"
      },
      "fraction": 0.5,
      "version": "128.0.6613.138",
      "fractionGroup": "195",
      "pinnable": false
    },
    {
      "name": "chrome/platforms/mac/channels/stable/versions/128.0.6613.139/releases/1726782833",
      "serving": {
        "startTime": "2024-09-19T21:53:53.861998Z"
      },
      "fraction": 0.25,
      "version": "128.0.6613.139",
      "fractionGroup": "195",
      "pinnable": false
    },
    {
      "name": "chrome/platforms/mac/channels/stable/versions/129.0.6668.58/releases/1726782833",
      "serving": {
        "startTime": "2024-09-19T21:53:53.861998Z"
      },
      "fraction": 0.25,
      "version": "129.0.6668.58",
      "fractionGroup": "195",
      "pinnable": false
    },
....
```


Linux channel seems to be updated though. https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases

CC @emilylange who helped me out with my last PR related to chrome update script.
