From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless: fix uploading files via local folder
Date: Fri, 01 Mar 2024 17:04:40 +0000
Message-ID: <292030.c1973556761@nixpkgs.nixlore.dev>
In-Reply-To: <292030@nixpkgs.nixlore.dev>
References: <292030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292030#issuecomment-1973556761
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I need any special settings for this to happen or what do I need to do?

I use the following configuration:

```
    # Enable Paperless-ngx
    services.paperless = {
        enable = true;
        mediaDir = "/data/paperless-ngx/Media";
        dataDir = "/data/paperless-ngx/Data";
        consumptionDir = "/data/samba/Paperless";
        consumptionDirIsPublic = true;
        address = "0.0.0.0";
        port = 58080;
        settings = {
            PAPERLESS_OCR_LANGUAGE = "deu+eng";
            PAPERLESS_FILENAME_FORMAT = "{created_year}/{created_month}/{correspondent}/{created_year}-{created_month}-{created_day} - {correspondent} - {title} - {document_type} - {tag_list}";
            PAPERLESS_OCR_USER_ARGS = "{\"invalidate_digital_signatures\": true}";
        };
    };
```


And before the fix I got that here:

https://github.com/paperless-ngx/paperless-ngx/issues/5943
