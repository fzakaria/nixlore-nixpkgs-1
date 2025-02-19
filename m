From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-{indicator-location,location-service}: init
Date: Wed, 19 Feb 2025 10:49:10 +0000
Message-ID: <383205.c2668270107@nixpkgs.nixlore.dev>
In-Reply-To: <383205@nixpkgs.nixlore.dev>
References: <383205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383205#issuecomment-2668270107
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, pretty sure this needs [lomiri-location-service](https://gitlab.com/ubports/development/core/lomiri-location-service) to really work (unless the GPS option magically works, but I expect that to be a Hybris/phone interface thing):

![image](https://github.com/user-attachments/assets/5fb4e84e-0eda-43a5-aed4-5a6071fd23d4)
![image](https://github.com/user-attachments/assets/f9e68624-95c8-43d4-b58f-93e5156f7198)

```
machine # [  127.824058] lomiri-system-settings[1496]: Could not get AccountsService property "LicenseBasePath" on interface "com.lomiri.location.providers.here.AccountsService" for object "/org/freedesktop/Accounts/User1000" : "org.freedesktop.DBus.Error.InvalidArgs" : "No such interface “com.lomiri.location.providers.here.AccountsService”"
machine # [  127.831645] lomiri-system-settings[1496]: Could not get AccountsService property "LicenseBasePath" on interface "com.lomiri.location.providers.here.AccountsService" for object "/org/freedesktop/Accounts/User1000" : "org.freedesktop.DBus.Error.InvalidArgs" : "No such interface “com.lomiri.location.providers.here.AccountsService”"
machine # [  127.886989] lomiri-system-settings[1496]: Exception  org.freedesktop.DBus.Error.ServiceUnknown: The name com.lomiri.trust.store.LomiriLocationService was not provided by any .service files
```
