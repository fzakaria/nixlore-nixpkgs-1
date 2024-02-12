From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yarn-berry: 4.0.1 -> 4.1.0
Date: Mon, 12 Feb 2024 16:16:16 +0000
Message-ID: <275387.c1939045629@nixpkgs.nixlore.dev>
In-Reply-To: <275387@nixpkgs.nixlore.dev>
References: <275387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275387#issuecomment-1939045629
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked deeply into the update script

Here's what the script does:
1. Gets the latest 50 tags on the `yarnpkg/berry` GitHub repo that begin with `@yarnpkg/cli/` which returns the following:
  ```json
  {
    "data": {
      "repository": {
        "tag": {
          "nodes": [
            {
              "name": "3.8.0"
            },
            {
              "name": "4.1.0"
            },
            {
              "name": "4.0.2"
            },
            {
              "name": "3.7.0"
            },
            {
              "name": "4.0.1"
            },
            {
              "name": "4.0.0"
            },
            {
              "name": "4.0.0-rc.53"
            },
            {
              "name": "3.6.4"
            },
            {
              "name": "4.0.0-rc.52"
            },
            {
              "name": "4.0.0-rc.51"
            },
            {
              "name": "4.0.0-rc.50"
            },
            {
              "name": "3.6.3"
            },
            {
              "name": "4.0.0-rc.49"
            },
            {
              "name": "3.6.2"
            },
            {
              "name": "4.0.0-rc.48"
            },
            {
              "name": "3.6.1"
            },
            {
              "name": "4.0.0-rc.47"
            },
            {
              "name": "4.0.0-rc.46"
            },
            {
              "name": "4.0.0-rc.45"
            },
            {
              "name": "3.6.0"
            },
            {
              "name": "4.0.0-rc.44"
            },
            {
              "name": "4.0.0-rc.43"
            },
            {
              "name": "3.5.1"
            },
            {
              "name": "4.0.0-rc.42"
            },
            {
              "name": "4.0.0-rc.41"
            },
            {
              "name": "3.5.0"
            },
            {
              "name": "4.0.0-rc.40"
            },
            {
              "name": "4.0.0-rc.39"
            },
            {
              "name": "4.0.0-rc.38"
            },
            {
              "name": "3.4.1"
            },
            {
              "name": "3.4.0"
            },
            {
              "name": "4.0.0-rc.37"
            },
            {
              "name": "4.0.0-rc.36"
            },
            {
              "name": "4.0.0-rc.35"
            },
            {
              "name": "4.0.0-rc.34"
            },
            {
              "name": "3.3.1"
            },
            {
              "name": "4.0.0-rc.33"
            },
            {
              "name": "4.0.0-rc.32"
            },
            {
              "name": "4.0.0-rc.31"
            },
            {
              "name": "4.0.0-rc.30"
            },
            {
              "name": "4.0.0-rc.29"
            },
            {
              "name": "3.3.0"
            },
            {
              "name": "4.0.0-rc.28"
            },
            {
              "name": "4.0.0-rc.27"
            },
            {
              "name": "4.0.0-rc.26"
            },
            {
              "name": "4.0.0-rc.25"
            },
            {
              "name": "4.0.0-rc.24"
            },
            {
              "name": "4.0.0-rc.23"
            },
            {
              "name": "3.2.4"
            },
            {
              "name": "4.0.0-rc.22"
            }
          ]
        }
      }
    }
  }
  ```
2. Then with jq's `select` it strips any prerelease version (any version containing a `-`)
3. Then with jq's `max_by` it gets the "highest" version (at the time of writing `3.8.0` is the newest tag which isn't higher than `4.1.0`)
4. That version is passed to `update-source-version`

Let me know if you have any questions.
