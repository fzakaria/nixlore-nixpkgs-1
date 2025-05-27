From: "soulwhisper" <soulwhisper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox-documents & netbox-floorplan-plugin: fails to launch for netbox
Date: Tue, 27 May 2025 02:36:13 +0000
Message-ID: <385193.c2910938535@nixpkgs.nixlore.dev>
In-Reply-To: <385193@nixpkgs.nixlore.dev>
References: <385193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385193#issuecomment-2910938535
X-GitHub-Login: soulwhisper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a strange error during building with updated [config](https://github.com/soulwhisper/nix-config/blob/main/hosts/_modules/nixos/services/netbox/default.nix)
```shell
  ~ > nixos-rebuild build --flake nix-config/.#nix-nas
building the system configuration...
error: builder for '/nix/store/7rw8npnvrc35harhgr8x0m1rsc6fbil8-python3.12-drf-extra-fields-3.7.0.drv' failed with exit code 1;
       last 25 log lines:
       >         Passing empty string as data should cause point to be removed
       >         """
       >         now = datetime.datetime.now()
       >         point = {
       >             "latitude": 49.8782482189424,
       >             "longitude": 24.452545489
       >         }
       >         saved_point = SavePoint(point=point, created=now)
       >         serializer = PointSerializer(data={'created': now, 'point': ''})
       >         self.assertTrue(serializer.is_valid())
       > >       self.assertEqual(serializer.validated_data['created'], saved_point.created)
       > E       AssertionError: datet[27 chars], 25, 4, 957536, tzinfo=zoneinfo.ZoneInfo(key='Europe/London')) != datet[27 chars], 25, 4, 957536)
       >
       > tests/test_fields.py:329: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_fields.py::Base64ImageSerializerTests::test_create - AssertionError: datet[27 chars], 25, 4, 470730, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::Base64ImageSerializerTests::test_create_with_base64_prefix - AssertionError: datet[27 chars], 25, 4, 783872, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::Base64ImageSerializerTests::test_create_with_webp_image - AssertionError: datet[27 chars], 25, 4, 804891, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::Base64ImageSerializerTests::test_remove_with_empty_string - AssertionError: datet[27 chars], 25, 4, 832012, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::Base64FileSerializerTests::test_create - AssertionError: datet[27 chars], 25, 4, 852542, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::Base64FileSerializerTests::test_create_with_base64_prefix - AssertionError: datet[27 chars], 25, 4, 870485, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::Base64FileSerializerTests::test_remove_with_empty_string - AssertionError: datet[27 chars], 25, 4, 889460, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::PointSerializerTest::test_create - AssertionError: datet[27 chars], 25, 4, 909593, tzinfo=zoneinfo.ZoneInfo(ke...
       > FAILED tests/test_fields.py::PointSerializerTest::test_remove_with_empty_string - AssertionError: datet[27 chars], 25, 4, 957536, tzinfo=zoneinfo.ZoneInfo(ke...
       > =================== 9 failed, 42 passed, 5 skipped in 2.48s ====================
       For full logs, run:
         nix log /nix/store/7rw8npnvrc35harhgr8x0m1rsc6fbil8-python3.12-drf-extra-fields-3.7.0.drv
error: 1 dependencies of derivation '/nix/store/b7249psj6m67176g4ll5n8gz0sggw95x-netbox-manage.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yr5a9m43zd5m2vmy07523q4fm6kgvaiv-unit-netbox-housekeeping.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4bsyg3vvi6phx3mmrbinqhmp8cp011bd-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mza158miy1kschnvafl40cddvmybc34q-netbox-manage_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/03l3nggmhxbs61yb43y3qp7pkarwwcxx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vgya3a4n5rwc3ffyrp7rb43bng8d0qzw-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0jjsm1hialagd2y5xvhr14gdz8x1ac9j-nixos-system-nix-nas-25.05.20250525.7c43f08.drv' failed to build
```
I disabled other services during tests. This is the error from netbox. @felbinger
