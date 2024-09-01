From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update grpc
Date: Sun, 01 Sep 2024 17:08:35 +0000
Message-ID: <337898.c2323428379@nixpkgs.nixlore.dev>
In-Reply-To: <337898@nixpkgs.nixlore.dev>
References: <337898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337898#issuecomment-2323428379
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on macos 12 x86_64 though:

```
Undefined symbols for architecture x86_64:
  "_google__protobuf__EnumOptions_msg_init", referenced from:
      __upb_EnumDefs_New in enum_def.c.o
  "_google__protobuf__EnumValueOptions_msg_init", referenced from:
      __upb_EnumValueDefs_New in enum_value_def.c.o
  "_google__protobuf__ExtensionRangeOptions_msg_init", referenced from:
      __upb_ExtensionRanges_New in extension_range.c.o
  "_google__protobuf__FeatureSetDefaults_msg_init", referenced from:
      _upb_DefPool_SetFeatureSetDefaults in def_pool.c.o
  "_google__protobuf__FeatureSet_msg_init", referenced from:
      _upb_DefBuilder_AddFileToPool in def_pool.c.o
      __upb_FieldDef_Create in field_def.c.o
      __upb_DefBuilder_GetOrCreateFeatureSet in def_builder.c.o
      __upb_DefBuilder_DoResolveFeatures in def_builder.c.o
  "_google__protobuf__FieldOptions_msg_init", referenced from:
      __upb_FieldDef_Create in field_def.c.o
  "_google__protobuf__FileDescriptorProto_msg_init", referenced from:
      __upb_DefPool_LoadDefInitEx in def_pool.c.o
  "_google__protobuf__FileOptions_msg_init", referenced from:
      __upb_FileDef_Create in file_def.c.o
  "_google__protobuf__MessageOptions_msg_init", referenced from:
      __upb_MessageDefs_New in message_def.c.o
  "_google__protobuf__MethodOptions_msg_init", referenced from:
      __upb_MethodDefs_New in method_def.c.o
  "_google__protobuf__OneofOptions_msg_init", referenced from:
      __upb_OneofDefs_New in oneof_def.c.o
  "_google__protobuf__ServiceOptions_msg_init", referenced from:
      __upb_ServiceDefs_New in service_def.c.o
ld: symbol(s) not found for architecture x86_64
```

when building `libupb_textformat_lib.43.0.0.dylib` or `libupb_json_lib.43.0.0.dylib`
