From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Mon, 13 May 2024 09:47:58 +0000
Message-ID: <297933.c2107127260@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2107127260
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have found something:
```
$ for x in ./result/google-cloud-sdk/.install/*.snapshot.json
      if string match -q '*-x86_64.snapshot.json' $x
          continue
      end

      if test (jq .components[].is_hidden $x) = "true"
          echo $x
      end
  end
./result/google-cloud-sdk/.install/anthoscli.snapshot.json
./result/google-cloud-sdk/.install/app-engine-grpc.snapshot.json
./result/google-cloud-sdk/.install/bq-nix.snapshot.json
./result/google-cloud-sdk/.install/cloud-build-local.snapshot.json
./result/google-cloud-sdk/.install/core-nix.snapshot.json
./result/google-cloud-sdk/.install/gcloud-deps.snapshot.json
./result/google-cloud-sdk/.install/gcloud-man-pages-nix.snapshot.json
./result/google-cloud-sdk/.install/gcloud-man-pages.snapshot.json
./result/google-cloud-sdk/.install/gcloud.snapshot.json
./result/google-cloud-sdk/.install/gsutil-nix.snapshot.json
./result/google-cloud-sdk/.install/istioctl.snapshot.json
```

Seems the ones that don't show up are the ones that are marked as hidden (except for istioctl which somehow shows up in one of the commands). So then we might be able to script the validation with these into consideration.
