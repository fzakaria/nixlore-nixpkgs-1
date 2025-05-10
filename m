From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 10 May 2025 17:54:25 +0000
Message-ID: <361571.c2869061932@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2869061932
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@williamvds Here is the debug output for `pihole-ftl-setup`:
```
+ set -eo pipefail
+ pihole=/nix/store/3cdrz34dwqp4rxhwm62q6ia9ixniaz9d-pihole-6.0.6/bin/pihole
+ jq=/nix/store/2yi7k5ay6xj73rbfqf170gms922rjm2d-jq-1.7.1-bin/bin/jq
+ '[' '!' -f /var/lib/pihole/gravity.db ']'
+ source /nix/store/3cdrz34dwqp4rxhwm62q6ia9ixniaz9d-pihole-6.0.6/usr/share/pihole/advanced/Scripts/api.sh
+ source /nix/store/3cdrz34dwqp4rxhwm62q6ia9ixniaz9d-pihole-6.0.6/usr/share/pihole/advanced/Scripts/utils.sh
+ any_failed=0
+ for i in 1 2 3
+ TestAPIAvailability
+ local chaos_api_list authResponse authStatus authData
++ /nix/store/vamfsrs9sqhibjcxdqzivmhwhlw0chc8-bind-9.20.7-dnsutils/bin/dig +short chaos txt local.api.ftl @127.0.0.1
+ chaos_api_list='"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"'
+ '[' -z '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' ']'
+ '[' '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' '!=' '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' ']'
+ '[' -n '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' ']'
+ API_URL='"http://127.0.0.1:8082/api/"'
+ API_URL='"http://127.0.0.1:8082/api/'
+ API_URL=http://127.0.0.1:8082/api/
++ /nix/store/lr1pnwv3l0ks6w5fbl7yn80lskgaksi6-curl-8.12.1-bin/bin/curl --connect-timeout 2 -skS -w '%{http_code}' http://127.0.0.1:8082/api/auth
+ authResponse='{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":3.9815902709960938e-05}401'
++ printf %s '{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":3.9815902709960938e-05}401'
++ /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/tail -c 3
+ authStatus=401
++ printf %s '{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":3.9815902709960938e-05}'
+ authData='{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":3.9815902709960938e-05}'
+ '[' '!' 401 = 200 ']'
+ '[' '!' 401 = 401 ']'
+ '[' 401 = 200 ']'
++ echo '{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":3.9815902709960938e-05}'
++ /nix/store/2yi7k5ay6xj73rbfqf170gms922rjm2d-jq-1.7.1-bin/bin/jq --raw-output .session.totp
+ needTOTP=false
+ break
+ '[' -n '' ']'
+ break
+ LoginAPI
+ '[' -z '' ']'
+ TestAPIAvailability
+ local chaos_api_list authResponse authStatus authData
++ /nix/store/vamfsrs9sqhibjcxdqzivmhwhlw0chc8-bind-9.20.7-dnsutils/bin/dig +short chaos txt local.api.ftl @127.0.0.1
+ chaos_api_list='"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"'
+ '[' -z '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' ']'
+ '[' '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' '!=' '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' ']'
+ '[' -n '"http://127.0.0.1:8082/api/" "https://127.0.0.1:8444/api/" "http://[::1]:8082/api/" "https://[::1]:8444/api/"' ']'
+ API_URL='"http://127.0.0.1:8082/api/"'
+ API_URL='"http://127.0.0.1:8082/api/'
+ API_URL=http://127.0.0.1:8082/api/
++ /nix/store/lr1pnwv3l0ks6w5fbl7yn80lskgaksi6-curl-8.12.1-bin/bin/curl --connect-timeout 2 -skS -w '%{http_code}' http://127.0.0.1:8082/api/auth
+ authResponse='{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":4.482269287109375e-05}401'
++ printf %s '{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":4.482269287109375e-05}401'
++ /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/tail -c 3
+ authStatus=401
++ printf %s '{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":4.482269287109375e-05}'
+ authData='{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":4.482269287109375e-05}'
+ '[' '!' 401 = 200 ']'
+ '[' '!' 401 = 401 ']'
+ '[' 401 = 200 ']'
++ echo '{"session":{"valid":false,"totp":false,"sid":null,"validity":-1,"message":"no SID provided"},"took":4.482269287109375e-05}'
++ /nix/store/2yi7k5ay6xj73rbfqf170gms922rjm2d-jq-1.7.1-bin/bin/jq --raw-output .session.totp
+ needTOTP=false
+ break
+ '[' -n '' ']'
+ '[' '' = false ']'
+ '[' -r /etc/pihole/cli_pw ']'
+ '[' '' = verbose ']'
+ '[' -z '' ']'
+ echo 'Please enter your password:'
Please enter your password:
+ secretRead
++ /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/stty -g
stty: 'standard input': Inappropriate ioctl for device
+ stty_orig=
```
