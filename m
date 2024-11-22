From: "LukaDeka" <LukaDeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Fri, 22 Nov 2024 19:43:00 +0000
Message-ID: <352657.c2494657892@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2494657892
X-GitHub-Login: LukaDeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var/log/seafile/server.log`:
```
2024-11-22 20:12:38 seafile-session.c(64): fileserver: web_token_expire_time = 3600
2024-11-22 20:12:38 seafile-session.c(76): fileserver: max_index_processing_threads= 3
2024-11-22 20:12:38 seafile-session.c(89): fileserver: fixed_block_size = 8388608
2024-11-22 20:12:38 seafile-session.c(101): fileserver: max_indexing_threads = 1
2024-11-22 20:12:38 ../common/seaf-utils.c(359): Use database Mysql
2024-11-22 20:12:38 http-server.c(195): fileserver: worker_threads = 10
2024-11-22 20:12:38 http-server.c(216): fileserver: cluster_shared_temp_file_mode = 600
```

`/var/log/seafile/seahub.log`:
```
2024-11-11 22:10:41,249 [WARNING] django.request:241 log_response Not Found: /phpMyAdmin6.0/index.php
2024-11-11 22:10:41,457 [WARNING] django.request:241 log_response Not Found: /sql/sqladmin/index.php
2024-11-11 22:10:41,639 [WARNING] django.request:241 log_response Not Found: /database/index.php
2024-11-11 22:10:41,808 [WARNING] django.request:241 log_response Not Found: /phpmyadmin_/index.php
2024-11-11 22:10:41,983 [WARNING] django.request:241 log_response Not Found: /sql/websql/index.php
2024-11-11 22:10:42,167 [WARNING] django.request:241 log_response Not Found: /phpMyAdmin4/index.php
2024-11-11 22:10:42,342 [WARNING] django.request:241 log_response Not Found: /mysql/pMA/index.php
2024-11-11 22:10:42,509 [WARNING] django.request:241 log_response Not Found: /dbadmin/index.php
2024-11-11 22:10:42,691 [WARNING] django.request:241 log_response Not Found: /shopdb/index.php
2024-11-11 22:10:42,866 [WARNING] django.request:241 log_response Not Found: /phpmyadmin1/index.php
2024-11-11 22:10:43,043 [WARNING] django.request:241 log_response Not Found: /admin/sqladmin/index.php
2024-11-11 22:10:43,225 [WARNING] django.request:241 log_response Not Found: /sql/phpmyadmin4/index.php
2024-11-11 22:10:43,415 [WARNING] django.request:241 log_response Not Found: /mysql/index.php
2024-11-11 22:10:43,597 [WARNING] django.request:241 log_response Not Found: /phpmyadmin2/index.php
2024-11-11 22:10:43,779 [WARNING] django.request:241 log_response Not Found: /db/webadmin/index.php
2024-11-11 22:10:43,954 [WARNING] django.request:241 log_response Not Found: /phpMyAdmin_/index.php
2024-11-11 22:10:44,137 [WARNING] django.request:241 log_response Not Found: /admin/index.php
2024-11-20 22:40:13,889 [INFO] xmlschema:1274 include_schema Include schema from 'file:///nix/store/mw73s9jfjfj6fpxqwlipx602711flbnd-python3.12-xmlschema-3.4.3/lib/python3.12/site-packages/xmlschema/schemas/XSD_1.1/xsd11-extra.xsd'
2024-11-20 22:40:21,934 [INFO] xmlschema:1274 include_schema Include schema from 'file:///nix/store/mw73s9jfjfj6fpxqwlipx602711flbnd-python3.12-xmlschema-3.4.3/lib/python3.12/site-packages/xmlschema/schemas/XSD_1.1/xsd11-extra.xsd'
2024-11-20 22:40:39,123 [INFO] xmlschema:1274 include_schema Include schema from 'file:///nix/store/mw73s9jfjfj6fpxqwlipx602711flbnd-python3.12-xmlschema-3.4.3/lib/python3.12/site-packages/xmlschema/schemas/XSD_1.1/xsd11-extra.xsd'
2024-11-20 22:41:11,820 [INFO] xmlschema:1274 include_schema Include schema from 'file:///nix/store/mw73s9jfjfj6fpxqwlipx602711flbnd-python3.12-xmlschema-3.4.3/lib/python3.12/site-packages/xmlschema/schemas/XSD_1.1/xsd11-extra.xsd'
2024-11-20 22:44:48,256 [INFO] xmlschema:1274 include_schema Include schema from 'file:///nix/store/mw73s9jfjfj6fpxqwlipx602711flbnd-python3.12-xmlschema-3.4.3/lib/python3.12/site-packages/xmlschema/schemas/XSD_1.1/xsd11-extra.xsd'
2024-11-20 22:45:08,860 [INFO] xmlschema:1274 include_schema Include schema from 'file:///nix/store/mw73s9jfjfj6fpxqwlipx602711flbnd-python3.12-xmlschema-3.4.3/lib/python3.12/site-packages/xmlschema/schemas/XSD_1.1/xsd11-extra.xsd'
2024-11-20 22:47:04,645 [INFO] xmlschema:1274 include_schema Include schema from 'file:///nix/store/mw73s9jfjfj6fpxqwlipx602711flbnd-python3.12-xmlschema-3.4.3/lib/python3.12/site-packages/xmlschema/schemas/XSD_1.1/xsd11-extra.xsd'
2024-11-20 22:47:23,136 [WARNING] seahub.auth.views:160 login Login attempt limit reached, show Captcha, email/username: luka.dekanozishvili1@gmail.com, ip: 149.233.41.155, attemps: 5
2024-11-20 22:47:35,632 [WARNING] seahub.auth.views:160 login Login attempt limit reached, show Captcha, email/username: luka.dekanozishvili1@gmail.com, ip: 149.233.41.155, attemps: 6
```
