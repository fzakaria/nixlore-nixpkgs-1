From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoqt: 4.2 -> 4.3
Date: Sat, 09 Mar 2024 00:54:56 +0000
Message-ID: <292845.c1986648803@nixpkgs.nixlore.dev>
In-Reply-To: <292845@nixpkgs.nixlore.dev>
References: <292845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292845#issuecomment-1986648803
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, surprisingly:

```
[anderson@hendrix:/tmp/0-PLAY]$ nix run --show-trace --print-build-logs .#photoqt
2024-03-08 21:53:34.525 [C] pqc_settings.cpp::int PQCSettings::migrate(QString)::420: WARNING: The current version number needs to be added to the migrate() functions
2024-03-08 21:53:34.535 [C] pqc_shortcuts.cpp::bool PQCShortcuts::migrate(QString)::436: WARNING: The current version number needs to be added to the migrate() functions

PhotoQt v4.2
 > Validating configuration... 
2024-03-08 21:53:34.539 [W] pqc_validate.cpp::bool PQCValidate::validateSettingsDatabase()::589: Error copying default db to tmp file
2024-03-08 21:53:34.539 [W] pqc_validate.cpp::bool PQCValidate::validateSettingsDatabase()::595: Error opening default database: "unable to open database file Error opening database"
2024-03-08 21:53:34.539 [W] ::::0: QSqlQuery::exec: database not open
2024-03-08 21:53:34.539 [W] pqc_validate.cpp::bool PQCValidate::validateSettingsDatabase()::602: Error getting list of tables: "No query Unable to fetch row"
 >> Failed: settings db
2024-03-08 21:53:34.544 [W] pqc_validate.cpp::bool PQCValidate::validateImageFormatsDatabase()::286: Error copying default db to tmp file
2024-03-08 21:53:34.544 [W] pqc_validate.cpp::bool PQCValidate::validateImageFormatsDatabase()::292: Error opening default database: "unable to open database file Error opening database"
2024-03-08 21:53:34.544 [W] ::::0: QSqlQuery::prepare: database not open
2024-03-08 21:53:34.544 [W] pqc_validate.cpp::bool PQCValidate::validateImageFormatsDatabase()::299: Error getting default columns: "No query Unable to fetch row"
 >> Failed: imageformats db
2024-03-08 21:53:34.544 [W] pqc_validate.cpp::bool PQCValidate::validateSettingsValues()::854: Error opening default database: "unable to open database file Error opening database"
2024-03-08 21:53:34.544 [W] ::::0: QSqlQuery::prepare: database not open
2024-03-08 21:53:34.544 [W] pqc_validate.cpp::bool PQCValidate::validateSettingsValues()::860: Error getting default data: "No query Unable to fetch row"
 >> Failed: settings values
 >> Done!

2024-03-08 21:53:34.586 [W] ::::0: QQmlApplicationEngine failed to load component
2024-03-08 21:53:34.586 [W] PQMainWindow.qml::::91: qrc:/src/qml/PQMainWindow.qml:91:5: Type PQImage unavailable
2024-03-08 21:53:34.586 [W] PQImage.qml::::478: qrc:/src/qml/image/PQImage.qml:478:33: Type PQFaceTagger unavailable
2024-03-08 21:53:34.586 [W] PQFaceTagger.qml::::67: qrc:/src/qml/image/PQFaceTagger.qml:67:9: Type PQMouseArea unavailable
2024-03-08 21:53:34.586 [W] PQMouseArea.qml::::4294967295: qrc:/src/qml/elements/PQMouseArea.qml: module "gtk2" is not installed
```
